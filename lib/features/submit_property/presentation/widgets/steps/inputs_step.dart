import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../data/models/property_settings_models.dart';
import '../../../data/models/submit_property_form_data.dart';
import '../../cubit/submit_property_cubit.dart';

class InputsStep extends StatelessWidget {
  final List<PropertyInput> inputs;
  final SubmitPropertyFormData formData;

  const InputsStep({
    super.key,
    required this.inputs,
    required this.formData,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.property_specs,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.property_specs_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          if (inputs.isEmpty)
            Center(
              child: Text(
                l10n.no_inputs_required,
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: inputs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final input = inputs[index];
                return _InputField(
                  input: input,
                  value: formData.inputValues[input.id],
                );
              },
            ),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final PropertyInput input;
  final dynamic value;

  const _InputField({
    required this.input,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubmitPropertyCubit>();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          input.placeholder,
          style: getMediumStyle(
            fontSize: FontSize.size14,
            fontFamily: FontConstant.cairo,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        
        if (input.isDropdown)
          _buildDropdown(context, cubit)
        else if (input.isCheckbox)
          _buildCheckbox(context, cubit)
        else
          _buildTextField(context, cubit),
      ],
    );
  }

  Widget _buildTextField(BuildContext context, SubmitPropertyCubit cubit) {
    return TextFormField(
      initialValue: value?.toString() ?? '',
      keyboardType: input.isNumber 
          ? const TextInputType.numberWithOptions(decimal: true) 
          : TextInputType.text,
      inputFormatters: input.isNumber
          ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))]
          : null,
      onChanged: (val) {
        cubit.updateInputValue(input.id, input.isNumber ? int.tryParse(val) ?? val : val);
      },
      decoration: InputDecoration(
        hintText: input.placeholder,
        hintStyle: getRegularStyle(
          fontSize: FontSize.size14,
          fontFamily: FontConstant.cairo,
          color: AppColors.textSecondary,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildDropdown(BuildContext context, SubmitPropertyCubit cubit) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: DropdownButtonFormField<int>(
        initialValue: value is int ? value : null,
        hint: Text(
          input.placeholder,
          style: getRegularStyle(
            fontSize: FontSize.size14,
            fontFamily: FontConstant.cairo,
            color: AppColors.textSecondary,
          ),
        ),
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: InputBorder.none,
        ),
        isExpanded: true,
        menuMaxHeight: 300,
        dropdownColor: Colors.white,
        items: input.options.map((option) {
          return DropdownMenuItem<int>(
            value: option.id,
            child: Text(
              option.option,
              style: getRegularStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
          );
        }).toList(),
        onChanged: (val) {
          if (val != null) cubit.updateInputValue(input.id, val);
        },
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context, SubmitPropertyCubit cubit) {
    final isChecked = value == true || value == 1 || value == '1';
    
    return GestureDetector(
      onTap: () {
        cubit.updateInputValue(input.id, !isChecked ? 1 : 0);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isChecked ? AppColors.primary : AppColors.borderColor,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isChecked ? Icons.check_box : Icons.check_box_outline_blank,
              color: isChecked ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                input.placeholder,
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
